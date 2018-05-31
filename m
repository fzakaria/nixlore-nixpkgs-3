From: "ThomasMader" <ThomasMader@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Linking frameworks on macOS fails in sandboxed mode
Date: Thu, 31 May 2018 03:51:16 +0000
Message-ID: <41099.c393393259@nixpkgs.nixlore.dev>
In-Reply-To: <41099@nixpkgs.nixlore.dev>
References: <41099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41099#issuecomment-393393259
X-GitHub-Login: ThomasMader
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We need multiple users for build separation, otherwise running multiple builds at the same time would be a security issue. Using /tmp is fine, just requires using unique names are used to avoid possible conflicts.

@LnL7 But that is not the case when building many applications and patching it is the same impossible task as for replacing /tmp with something else.
Is there an open issue for fixing /tmp to be namespaced by user as it seems to be done under Linux?
Another solution would be to remember all files touched by the build and removing them when not needed anymore. This is not nice but still better then the current situation.

What I don't understand about this problem though is that if a build already ran on the very same Darwin machine, the file on which the build fails needs to be the same each time. It must fail on the first access to a file in /tmp if the previous build was done with a different user.
As shown in https://github.com/NixOS/nixpkgs/issues/41099#issuecomment-392586725 this is not the case. The  GrahamBorg machine failed later not at posix.mak:134.
But maybe the GrahamBorg machine failure is another problem entirely as the problem file is under /var/tmp.
