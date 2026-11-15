From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] lib.options: add `optionToDoc`
Date: Sun, 15 Nov 2026 21:17:23 +0000
Message-ID: <553364.rc4580276501@nixpkgs.nixlore.dev>
In-Reply-To: <553364.patch.b220ba6abc34@nixpkgs.nixlore.dev>
References: <553364@nixpkgs.nixlore.dev> <553364.patch.b220ba6abc34@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553364#discussion_r4580276501
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261115211723.Ak9GCt5JLU5OzOmPzMuzxafFZLX9c03bLrrOP1UKihE@z>

> diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
> @@ -3565,6 +3365,446 @@ runTests {
>      ];
>    };
>  
> +  testOptionToDoc = {

if the intent in this PR is to generate valid JSON Schema, it could make sense to have some tests actually use [ajv](https://ajv.js.org/) to validate that various inputs to in fact yield a valid schema.
