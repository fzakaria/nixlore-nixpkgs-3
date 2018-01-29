From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mesa_drivers_glvnd: init
Date: Mon, 29 Jan 2018 06:45:35 +0000
Message-ID: <34282.c361154091@nixpkgs.nixlore.dev>
In-Reply-To: <34282@nixpkgs.nixlore.dev>
References: <34282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34282#issuecomment-361154091
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@avnik 
> I feel, better to have libglvnd as "default" libGL provider, used to build all software (it have fewer dependencies, than mesa-nonglu, so will be build faster and earlier, so more packages would be built on CI).

We discussed this on IRC already:
> vcunat: ... but it's difficult to find time for larger changes (or more risky ones).
> gchristensen: it still requires holistic thinking about how it interacts with the rest of the systems

So not now, sorry. The next step is also drop that `LD_LIBRARY_PATH=/run/opengl-driver/lib` hack, once all drivers are ready to by picked by libglvnd.
