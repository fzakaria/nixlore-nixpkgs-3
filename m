From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Meson no longer able to pick up Boost
Date: Mon, 27 Apr 2020 14:59:55 +0000
Message-ID: <86131.c620041223@nixpkgs.nixlore.dev>
In-Reply-To: <86131@nixpkgs.nixlore.dev>
References: <86131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86131#issuecomment-620041223
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think creating a directory containing `meson.build` file with 

```meson
project(
	'pulseeffects',
	'c',
	'cpp',
	default_options : ['cpp_std=c++17','buildtype=debugoptimized'],
	version: '4.7.2',
	meson_version: '>= 0.40.0'
)
dependency('boost', version: '>=1.65', modules:['system','filesystem'])
```

and changing the pulseeffects `src` to point to that and removing all dependencies except for `meson`, `ninja` and `boost` from the `pulseeffects` expression might avoid that.

Or you can clone `meson`, update that and use it for `pulseeffects`. That should limit the fallback even more (if `boost` or `ninja` depend on `meson` transitively).
