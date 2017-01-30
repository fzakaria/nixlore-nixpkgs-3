From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vulkan-loader: 1.0.26.0 -> 1.0.39.1
Date: Mon, 30 Jan 2017 13:00:16 +0000
Message-ID: <22284.c276056679@nixpkgs.nixlore.dev>
In-Reply-To: <22284@nixpkgs.nixlore.dev>
References: <22284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22284#issuecomment-276056679
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been working on graphics (including Vulkan) support lately. Do we really need those patches? I'm not sure if there are any benefits from using `XDG_DATA_DIRS` for this instead of just patching loader to use `mesa.driverLink`, i.e.;

```
  NIX_CFLAGS_COMPILE = [
    "-UEXTRASYSCONFDIR"
    ''-DEXTRASYSCONFDIR="${mesa_noglu.driverLink}/share"''
  ];
```

EDIT: This is about `vulkan-loader` patches, not `glslang`.
