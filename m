From: "IreneKnapp" <IreneKnapp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bazel is not supported on darwin
Date: Wed, 21 Dec 2016 05:05:27 +0000
Message-ID: <20579.c268436453@nixpkgs.nixlore.dev>
In-Reply-To: <20579@nixpkgs.nixlore.dev>
References: <20579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20579#issuecomment-268436453
X-GitHub-Login: IreneKnapp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, on further investigation, it is specifically trying to do a recursive bind-mount of /sys into the chroot directory, and that is failing. The reason that it fails with /sys but succeeds with / and /proc is that it is already running in some sort of chroot, and that environment doesn't have all the top-level directories that the outer one does. If it got that far, it would also need /var, /run, and /home.

I don't think Bazel actually needs those directories, and I'm currently experimenting with a modified copy of user-chroot.rb which doesn't try to mount them. So far, the bazel executable produced this way can produce working Java programs, but fails to find the "as" command when asked to compile C++. I'm reasonably sure this is an unrelated problem, but it highlights the need for more automated tests...

The main users of buildFHSUserEnv are things like Steam, which definitely need those mounts set up, so I don't think changing the behavior is a good idea. Perhaps the best fix is to fork it, and create buildFHSBuildEnv, which for now would only differ in the set of mounts it creates? That seems like a lot of work...
