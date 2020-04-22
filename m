From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fixed apparmor module issue #26463
Date: Wed, 22 Apr 2020 14:52:23 +0000
Message-ID: <82659.rc413052967@nixpkgs.nixlore.dev>
In-Reply-To: <82659.patch.e3b364f33456@nixpkgs.nixlore.dev>
References: <82659@nixpkgs.nixlore.dev> <82659.patch.e3b364f33456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82659#discussion_r413052967
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/apparmor.nix b/nixos/modules/security/apparmor.nix
> @@ -29,6 +39,577 @@ in
> [...]
> +     services.journald.forwardToSyslog = true;
> +     services.rsyslogd = {
> +       enable = true;
> +       extraConfig = ''
> +         $ModLoad imklog
> +         kern.*			     -/var/log/messages
> +       '';
> +     };

Wouldn't it be preferable to use the Audit framework? 

And what if audit(d) is already enabled, and the user explicitly enables Apparmor? Won't this change break existing setups?
