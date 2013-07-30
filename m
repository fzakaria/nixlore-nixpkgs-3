From: "cillianderoiste" <cillianderoiste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: how to customize modules available to ipython?
Date: Tue, 30 Jul 2013 11:50:11 +0000
Message-ID: <64.c21785472@nixpkgs.nixlore.dev>
In-Reply-To: <64@nixpkgs.nixlore.dev>
References: <64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64#issuecomment-21785472
X-GitHub-Login: cillianderoiste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bjornfor 

> I mean, we could use myEnvFun things for tons of things, for example:
> 
>    python stuff: python, ipython, with custom modules
>    browsing web: chromium, firefox
>    photo stuff: gimp, gwenview
>    scm stuff: git and mercurial
>    ...

I'm not quite sure I understand, so I'm trying to think of a concrete example. If I remember correctly, Kdenlive looks for command line tools on the PATH e.g. for creating DVDs. I suspect that it also resolves paths to the nix store so you have to reconfigure it after upgrading. Maybe I'm wrong about the details, but I hope it serves as an example.

Ideally (IMO), these optional run time dependencies should be specified in a wrapper, and the fact that it can find them on the PATH is a bug. When you talk about using myEnvFun for the applications above is this the kind of thing you have in mind? I guess you are also talking about plugins, e.g. for chromium and firefox which aren't found on PATH but from looking up other environment variables.

In my mind, the worst that can happen in these cases is that a particular capability of the application will disappear or fail. That's a pain, but it should be possible to fix in the wrapper.

When it comes to python, my fear is that someone installs a random module and things totally unrelated break. Perhaps wicd or pavucontrol fail to start and they can no longer connect to the network or use audio.

On the other hand, it would be nice if the python interpreter (ipython, IDE's and other tools) could see python modules installed in the user profile.

Perhaps we should add an option to the python wrapper which allows some things to explicitly ignore PYTHONPATH e.g. wicd, and others to take it into account?
