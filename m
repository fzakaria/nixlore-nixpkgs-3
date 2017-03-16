From: "bennofs" <bennofs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd.services.<foo>.path and buildInput hooks?
Date: Thu, 16 Mar 2017 17:21:48 +0000
Message-ID: <22498.c287129960@nixpkgs.nixlore.dev>
In-Reply-To: <22498@nixpkgs.nixlore.dev>
References: <22498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22498#issuecomment-287129960
X-GitHub-Login: bennofs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think this is a good idea. It conflates the build- and run-time environment. For example, do you really want to pull in `stdenv` and `PKG_CONFIG_DIRS` and your runtime environment for services? That feels wrong to me.

I believe that there are better, different solutions for these problems. For python packages for example, you should not need to explictly set `PYTHONPATH`. Instead, use either `pythonWithPackages` or package your app as a full derivation and then use it in your service. The python builder will make sure that all binaries of your app are wrapped such that `PYTHONPATH` gets set before running them. A similar solution should be possible for `JAVA_HOME`.
