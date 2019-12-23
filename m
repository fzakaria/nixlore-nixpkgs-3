From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add NVIDIA licenses
Date: Mon, 23 Dec 2019 11:55:02 +0000
Message-ID: <76233.rc360863426@nixpkgs.nixlore.dev>
In-Reply-To: <76233.patch.f2f24fedb8a3@nixpkgs.nixlore.dev>
References: <76233@nixpkgs.nixlore.dev> <76233.patch.f2f24fedb8a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76233#discussion_r360863426
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/cudnn/generic.nix b/pkgs/development/libraries/science/math/cudnn/generic.nix
> @@ -52,7 +52,7 @@ stdenv.mkDerivation {
>    meta = with stdenv.lib; {
>      description = "NVIDIA CUDA Deep Neural Network library (cuDNN)";
>      homepage = "https://developer.nvidia.com/cudnn";
> -    license = licenses.unfree;

Same as the above comment (Sec 1.2)
```
These are the distribution requirements for you to exercise the distribution grant:

    1. Your application must have material additional functionality, beyond the included portions of the SDK.
    2. The distributable portions of the SDK shall only be accessed by your application.
    3. The following notice shall be included in modifications and derivative works of sample source code distributed: “This software contains source code provided by NVIDIA Corporation.”
    4. Unless a developer tool is identified in this Agreement as distributable, it is delivered for your internal use only.
    5. Unless a developer tool is identified in this Agreement as distributable, it is delivered for your internal use only.
    6. You agree to notify NVIDIA in writing of any known or suspected distribution or use of the SDK not in compliance with the requirements of this Agreement, and to enforce the terms of your agreements with respect to distributed SDK.
```
Point 1 and 2 would indicate that it is **not** allowed to redistribute the SDK itself.
