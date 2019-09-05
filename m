From: "rehno-lindeque" <rehno-lindeque@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [Do Not Merge [yet]] Update jupyterlab
Date: Thu, 05 Sep 2019 17:04:03 +0000
Message-ID: <67423.c528469594@nixpkgs.nixlore.dev>
In-Reply-To: <67423@nixpkgs.nixlore.dev>
References: <67423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67423#issuecomment-528469594
X-GitHub-Login: rehno-lindeque
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the link I posted may have gotten lost in the noise. @costrouc posted a detailed description over here:

* https://discourse.nixos.org/t/allowing-multiple-versions-of-python-package-in-pythonpath-nixpkgs/3849 
* An example here: https://github.com/costrouc/python-multiple-versions
* The code I posted above uses `python-rewrite-imports` which is the main technique he proposes.

As a proof point, I did manage to get jupyterlab 1.1.1 working using `python-rewrite-imports`, though I think it's a little unfortunate you have to use it in both the package as well as packages that depend on it to make this work... (I ended up abandoning my attempt because of difficulties with extensions in jupyterlab > 1.0.0, it worked otherwise)

I suppose a detailed discussion probably wants to go to discourse or an rfc though. I feel as though both approaches have merit, but I'm not a regular contributor.
