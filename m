From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginx: Enable HSTS when forceSSL is on
Date: Sat, 27 Apr 2019 00:32:10 +0000
Message-ID: <26681.c487238725@nixpkgs.nixlore.dev>
In-Reply-To: <26681@nixpkgs.nixlore.dev>
References: <26681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26681#issuecomment-487238725
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Anyway, I’m thinking about something like:
> 
> ```
> virtualHosts."example.com" = {
>   sslStrict = {
>     enable = false;
>     maxAge = 31536000;
>     includeSubDomains = true;
>   };
> };
> ```

Yeah, that looks good!
We probably shouldn't, like the others mentioned, turn it on by default. But I think we can make the case that `recommendedTlsSettings` turns it on.
Oh and `includeSubDomains` should be false by default.
We should also probably set the default `maxAge` to a low number (like an hour) and also recommend in the docs to set it higher. (Which `recommendedTlsSettings` could do)

> I am also inclined towards always sending the header, but setting `max-age=0` if `enable` is `false`. That way changing `enable` to `false` will actually _disable_ HSTS, not just stop sending the header.

Hmm, no I think people wouldn't expect that. You don't want to mess with the entire domain if not explicitly opted in.
