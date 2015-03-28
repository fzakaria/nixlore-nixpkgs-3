From: "spwhitt" <spwhitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg: improve cross platform support & fix licensing issues, resolves #7013
Date: Sat, 28 Mar 2015 16:02:10 +0000
Message-ID: <7047.c87254909@nixpkgs.nixlore.dev>
In-Reply-To: <7047@nixpkgs.nixlore.dev>
References: <7047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7047#issuecomment-87254909
X-GitHub-Login: spwhitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently checking if a package is null causes it to evaluate. For instance, the following line:

```
(mkFlag (v4l_utils != null && isLinux) "0.9" "libv4l2")
```

contains `v4l_utils != null`. This evaluates the `v4l_utils` package, which results in an error on Darwin since this package is not supported. The easiest way to fix this is to swap the arguments to `&&`:

```
(mkFlag (isLinux && v4l_utils != null) "0.9" "libv4l2")
```

but this is potentially brittle.
