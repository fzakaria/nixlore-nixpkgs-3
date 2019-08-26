From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages: Switch to lib.makeScope for `overrideScope` support
Date: Mon, 26 Aug 2019 05:59:40 +0000
Message-ID: <67422.c524727146@nixpkgs.nixlore.dev>
In-Reply-To: <67422@nixpkgs.nixlore.dev>
References: <67422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67422#issuecomment-524727146
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What is the point of doing such an override if you cannot put multiple
packages in an env anyway?

On Sun, Aug 25, 2019, 23:14 Silvan Mosberger <notifications@github.com>
wrote:

> @jonringer <https://github.com/jonringer> Yeah I think that would create
> such a conflicting env because of how buildInputs treats python packages,
> but if you do this it should work:
>
> {
>   buildInputs = [
>     jupyterlab_server
>     (python3.withPackages (p: [ p.jsonschema ]))
>   ];
> }
>
> —
> You are receiving this because you were mentioned.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/67422?email_source=notifications&email_token=AAQHZ32COESAP6BJ3GZGVCLQGLY47A5CNFSM4IPH2SOKYY3PNVWWK3TUL52HS4DFVREXG43VMVBW63LNMVXHJKTDN5WW2ZLOORPWSZGOD5C33EI#issuecomment-524664209>,
> or mute the thread
> <https://github.com/notifications/unsubscribe-auth/AAQHZ346GCJYZLQJTYNKKQ3QGLY47ANCNFSM4IPH2SOA>
> .
>
