From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildFHSUserEnv: Create a setuid wrapper
Date: Sun, 01 Jan 2017 12:16:18 +0000
Message-ID: <21387.c269900948@nixpkgs.nixlore.dev>
In-Reply-To: <21387@nixpkgs.nixlore.dev>
References: <21387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21387#issuecomment-269900948
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now, the above presumes that the stub absolutely needs to run the target process within the user namespace.  Even then, I think a stub is superior, because 1) it can be toggled by the admin without rebooting/switching kernels & so is much more convenient; 2) you *can* control who gets to use the stub via policy (at the process level), which ought to somewhat mitigate the issue.
