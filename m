From: "richardlarocque" <richardlarocque@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mosquitto: Explicitly configure password file
Date: Sun, 06 Aug 2017 22:48:43 +0000
Message-ID: <27131.c320537973@nixpkgs.nixlore.dev>
In-Reply-To: <27131@nixpkgs.nixlore.dev>
References: <27131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27131#issuecomment-320537973
X-GitHub-Login: richardlarocque
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've clobbered this PR with a new version.  The merge commit is gone now.

Your point about backwards compatibility is a good one.  I've updated the PR to make this change opt-in.  Users must set the `checkPasswords` flag to get the new behavior.

I believe this change has no direct effect on the use of `hashedPassword` configs.  I believe that the flow recommended in the docs (using `mkpasswd` to generate the hash) doesn't work.  Generating hashes with `mosquitto_passwd` gives me different hash values, and those values seem to work just fine.

If I'm right, then the effect of this change will be that many users who *thought* they had hashed their passwords correctly will find out that their hashes and passwords do not match.  Previously, it would have appeared to work because the server accepted *any* password as valid, regardless of what hash was specified.

But all of that only comes into play if they toggle on the flag.  It defaults to providing the old behavior, so any hashed password value is acceptable.
