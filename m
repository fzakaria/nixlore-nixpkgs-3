From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Generators default values
Date: Thu, 29 Mar 2018 09:07:53 +0000
Message-ID: <37874.rc177995475@nixpkgs.nixlore.dev>
In-Reply-To: <37874.rc177896550@nixpkgs.nixlore.dev>
References: <37874@nixpkgs.nixlore.dev> <37874.rc177896550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37874#discussion_r177995475
X-GitHub-Login: Profpatsch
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

Ah, is that confusing? I added the `{}` to make it easier to see that it’s an attrset, which is of course not the formally correct way. If it tripped you up, I think I’ll revert that.
