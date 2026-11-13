From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] modular-services: add user creation/spec support
Date: Fri, 13 Nov 2026 17:07:34 +0000
Message-ID: <579760.rc4566301526@nixpkgs.nixlore.dev>
In-Reply-To: <579760.patch.4c8b422e00dd@nixpkgs.nixlore.dev>
References: <579760@nixpkgs.nixlore.dev> <579760.patch.4c8b422e00dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579760#discussion_r4566301526
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261113170734.kilN69FufDTmodn4G8_NI6yAidO9YDJuBhqYeiOhxQk@z>

> diff --git a/doc/build-helpers/testers.chapter.md b/doc/build-helpers/testers.chapter.md
> @@ -862,4 +864,8 @@ The following compliance items are not yet automated and must be verified manual
>    A service with `warnings = [ "..." ]` must surface the warning to the user.
>    On NixOS these are `builtins.warn` messages emitted during evaluation.
>  
> +- **sharedDir is writable by every service user.**
> +  Services may run as distinct users (per-service identity is the default on platforms that support users), and each of them writes to its own subdirectory of `sharedDir`.
> +  The integration must ensure `sharedDir` is available and writable by all of them; on NixOS this is done with a `systemd.tmpfiles.rules` entry creating it with mode `1777`.

```suggestion
  The integration must ensure `sharedDir` is available and writable by all of them.
```

Avoid bitrot
