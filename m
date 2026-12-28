From: "yangm97" <yangm97@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/{systemd,console}: fix `localectl list-keymaps` and `list-locales`
Date: Mon, 28 Dec 2026 14:29:54 +0000
Message-ID: <445146.c8153548504@nixpkgs.nixlore.dev>
In-Reply-To: <445146@nixpkgs.nixlore.dev>
References: <445146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445146#issuecomment-8153548504
X-GitHub-Login: yangm97
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228142954.-xVOi0g-AzapGSc67OcpedqhOaDEr9O4nbFqla0FD2Y@z>

> Systemd needs env vars inconsistently on both services and CLI tools, and the reviewer disagreed with global env vars and instead suggested a localectl wrapper, which I never got around to implementing because I disagreed and thought it was a bad idea, and have just been carrying this patch to my local nixpkgs since then

That is unfortunate. 

> Systemd docs [clearly state](https://github.com/systemd/systemd/blob/v260.1/docs/ENVIRONMENT.md?plain=1#L377) that all 3 of these vars should be applicable to both localectl and systemd-localed.
IMO this could be considered a bug in upstream docs, as, for example, SYSTEMD_XKB_DIRECTORY is clearly not used anywhere other than by localectl itself.

It also claims that they apply to `systemd-firstboot`. Has anyone contacted upstream about this docs-implementation disparity? If they are open for a patch that makes the implementation match the current docs, our side would have a much easier time because then we could get rid of the global vars and not wrap `localectl`. 

But in the meantime, could you consider merging this with the global variables and maybe a link to an upstream issue in the comments? Because currently, using NixOS with anything other than the default (English) language and keyboard is a rabbit hole of things not working for esoteric reasons (for instance, I only learned about this PR because a broken `localectl` has downstream consequences in KDE Plasma).

#588148 fixes `list-locales` but not `list-keymaps`
