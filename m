From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Running pkexec without a graphical agent fails even with falling back onto pkttyagent - polkit-agent-helper-1: error response to PolicyKit daemon: GDBus.Error:org.freedesktop.PolicyKit1.Error.Failed: No session for cookie
Date: Fri, 05 Nov 2021 20:40:07 +0000
Message-ID: <18012.c962206634@nixpkgs.nixlore.dev>
In-Reply-To: <18012@nixpkgs.nixlore.dev>
References: <18012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18012#issuecomment-962206634
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

patching polkit with https://gitlab.freedesktop.org/polkit/polkit/-/merge_requests/59

works 
```
  nixpkgs.overlays = [
      (self: super: {
        polkit = super.polkit.overrideAttrs (oldAttrs: {
          patches = oldAttrs.patches ++ [
            (super.fetchpatch {
              url = "https://gitlab.freedesktop.org/polkit/polkit/-/commit/716a273ce0af467968057f3e107156182bd290b0.patch";
              sha256 = "sha256-hOJJhUmxXm87W1ZU9Y1NJ8GCyKvPjbIVtCHlhRGlN8k=";
            })];
        });
      })
    ];
```
```
pkexec pwd
==== AUTHENTICATING FOR org.freedesktop.policykit.exec ====
Authentication is needed to run `/run/current-system/sw/bin/pwd' as the super user
Multiple identities can be used for authentication:
 1.  artturin
 2.  user2
Choose identity to authenticate as (1-2): 1
Password:
==== AUTHENTICATION COMPLETE ====
/root
```
