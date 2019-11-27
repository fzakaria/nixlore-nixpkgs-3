From: "Qubasa" <Qubasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Firefox with extensions and global config
Date: Wed, 27 Nov 2019 21:45:42 +0000
Message-ID: <74297.c559261408@nixpkgs.nixlore.dev>
In-Reply-To: <74297@nixpkgs.nixlore.dev>
References: <74297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74297#issuecomment-559261408
X-GitHub-Login: Qubasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe mention that the page is in German?
> , activateAntiTracking ? true
> , enableDarkDevTools ? true
> This is just colour scheme application? Why set it to not-upstream-default? Maybe also add a default-off option for honouring userChrome.css?

I changed the enableDarkDevTools to false and made a note that the link is a german website.
I also added the options "enableUserchromeCSS".

> What is the promise here? Enable the Enterprise policy? Policy plus some extra about:config settings? Will the set of extras be updated? I think a nice first step would be to have policies and config entries as two attrset arguments, with commented defaults and `deepMerge` of the arguments on top of the defaults. And use exactly the upstream names/paths.

This is already the case. The options `extraPrefs` and `extraPolicies` do exactly that. The other options are convenience features that I think are important to make visible and abstract away. Because otherwise nobody knows these options are available or how exactly to set them ( as often times you have to set multiple settings in userPref.json and in the enterprise Policy to have the desired effect)
