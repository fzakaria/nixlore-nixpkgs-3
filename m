From: "GrabbenD" <GrabbenD@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Running pkexec without a graphical agent fails even with falling back onto pkttyagent - polkit-agent-helper-1: error response to PolicyKit daemon: GDBus.Error:org.freedesktop.PolicyKit1.Error.Failed: No session for cookie
Date: Fri, 31 Mar 2023 20:50:28 +0000
Message-ID: <18012.c1492592454@nixpkgs.nixlore.dev>
In-Reply-To: <18012@nixpkgs.nixlore.dev>
References: <18012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18012#issuecomment-1492592454
X-GitHub-Login: GrabbenD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> nixpkgs.overlays = [
>   (self: super: {
>     polkit = super.polkit.overrideAttrs (oldAttrs: {
>       patches = oldAttrs.patches ++ [
>         (super.fetchpatch {
>           url = "https://gitlab.freedesktop.org/polkit/polkit/-/commit/716a273ce0af467968057f3e107156182bd290b0.patch";
>           sha256 = "sha256-hOJJhUmxXm87W1ZU9Y1NJ8GCyKvPjbIVtCHlhRGlN8k=";
>         })];
>     });
>   })
> ];
> ```
Thanks @Artturin ([^](https://github.com/NixOS/nixpkgs/issues/18012#issuecomment-962206634))!
I'm able to enter the password from the shell now
