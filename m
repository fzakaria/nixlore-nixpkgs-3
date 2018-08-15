From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/shells: Avoid overriding the environment for other child shells
Date: Wed, 15 Aug 2018 00:47:07 +0000
Message-ID: <44720.c413060627@nixpkgs.nixlore.dev>
In-Reply-To: <44720@nixpkgs.nixlore.dev>
References: <44720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44720#issuecomment-413060627
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't like how complicated this gets, especially in the `bash` case. AFAICS all the cited issues are about simple env reset. Why do you treat login shells differently then?

For instance, in bash case, why can't you leave everything as it was, remove `${config.system.build.setEnvironment.text}` from `shellInit` and add

```
# Make sure we have a working environment
if [ -z "$__NIXOS_SET_ENVIRONMENT_DONE" ]; then
    ${config.system.build.setEnvironment.text}
fi
```

to `/etc/profile`? Am I missing something?

(Btw, I also think that this is a good time to rethink #30418. IMHO rc files that generates are pretty unreadable.)
