From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Generators default values
Date: Wed, 28 Mar 2018 21:30:15 +0000
Message-ID: <37874.rc177896550@nixpkgs.nixlore.dev>
In-Reply-To: <37874.patch.2ef7297d511e@nixpkgs.nixlore.dev>
References: <37874@nixpkgs.nixlore.dev> <37874.patch.2ef7297d511e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37874#discussion_r177896550
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/functions.xml b/doc/functions.xml
> @@ -221,16 +221,68 @@
> 
>    <para>
>      All generators follow a similar call interface: `generatorName
> -    configFunctions data`, where <literal>configFunctions</literal> is a
> -    set of user-defined functions that format variable parts of the content.
> +    { configFunctions } data`, where <literal>configFunctions</literal> is

Really? As I can see this doesn't seem to be the case, it's still like `toINI { mkSectionName = ... }` and not `toINI { configFunctions.mkSectionName = ... }`, did I miss something? And if yes, then it's a backwards-incompatibility and should have a release notes entry.
