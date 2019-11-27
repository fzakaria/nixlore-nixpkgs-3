From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Firefox with extensions and global config
Date: Wed, 27 Nov 2019 07:16:49 +0000
Message-ID: <74297.c558962490@nixpkgs.nixlore.dev>
In-Reply-To: <74297@nixpkgs.nixlore.dev>
References: <74297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74297#issuecomment-558962490
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  # For more information about anti tracking
>  # vist https://wiki.kairaven.de/open/app/firefox

Maybe mention that the page is in German?

>  , activateAntiTracking ? true

What is the promise here? Enable the Enterprise policy? Policy plus some extra about:config settings? Will the set of extras be updated?

I think a nice first step would be to have policies and config entries as two attrset arguments, with commented defaults and `deepMerge` of the arguments on top of the defaults. And use exactly the upstream names/paths.

>  , enableDarkDevTools ? true

This is just colour scheme application? Why set it to not-upstream-default?

Maybe also add a default-off option for honouring userChrome.css?
