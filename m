From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libglvnd, ocl-icd, vulkan-loader: Add /run/opengl-driver(-32) to RUNPATH.
Date: Tue, 21 May 2019 15:22:59 +0000
Message-ID: <60985.c494438305@nixpkgs.nixlore.dev>
In-Reply-To: <60985@nixpkgs.nixlore.dev>
References: <60985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60985#issuecomment-494438305
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I didn't mean libGL, rather any drivers themselves. Nvidia has this problem as I mentioned if one has nvidia_x11 in their RUNPATH for some reason, but also mesa_drivers. I think there were several cases where packages were linked to mesa_drivers or nvidia_x11 but I'll recheck this.

On May 21, 2019 6:17:54 PM GMT+03:00, Ambroz Bizjak <notifications@github.com> wrote:
>ambrop72 commented on this pull request.
>
>
>
>> @@ -80,6 +81,16 @@ stdenv.mkDerivation rec {
>   --prefix PYTHONPATH : ${pythonPackages.numpy}/${python.sitePackages}
>     '';
>
>+  # Set RUNPATH so that libcuda and libnvrtc in
>/run/opengl-driver(-32)/lib can be
>+  # found. See the explanation in libglvnd.
>+  postFixup = optionalString cudaSupport ''
>+    for program in $out/bin/blender $out/bin/.blender-wrapped; do
>+      isELF "$program" || continue
>+      origRpath=$(patchelf --print-rpath "$program")
>+      patchelf --set-rpath "$origRpath:${libGL_driver.driverLink}/lib"
>"$program"
>
>There is only one libGL that can be linked to, that is the one from
>`libglvnd`. Neither the `mesa_drivers` nor `nvidia-x11` provide a libGL
>that can be linked to, only `libGL_vendor` that is dlopen-ed from
>`libglvnd`. I do not see any case where this RPATH adjustment would
>need to override some default library. Adding the RPATH at the end
>should reduce the performance impact to normal library loading.
>
>--
>You are receiving this because you were mentioned.
>Reply to this email directly or view it on GitHub:
>https://github.com/NixOS/nixpkgs/pull/60985#discussion_r286082442

--
Nikolay.
