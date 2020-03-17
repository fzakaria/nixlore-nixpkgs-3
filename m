From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mesa: restore OpenCL support.
Date: Tue, 17 Mar 2020 13:04:12 +0000
Message-ID: <82729.c600059203@nixpkgs.nixlore.dev>
In-Reply-To: <82729@nixpkgs.nixlore.dev>
References: <82729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82729#issuecomment-600059203
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@athas As you said, this should be behind a guard like `enableOpenCL`.

I would suggest to create a package `mesa-opencl = mesa.override { enableOpenCL = true; }` or maybe an output like `mesa.opencl`, if possible.
Then just adding it to `opengl.extraPackages` should install the ICD and the driver.

> If someone can tell me how to best test this, I'll give it a go!

If you build mesa from you nixpkgs checkout, you can install it in you system by using the (internal) `opengl.package` option. Alternatively, add it to `opengl.extraPackages` if you only want to test openCL.

To test wheter the openCL driver can be loaded you can use `opengl-info`.
I have a small program that uses an OpenCL kernel to compute the Hurst exponent laying around, I could give you that but I'm sure there are better tests.
