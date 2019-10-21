From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clfft: init at 2.12.2
Date: Mon, 21 Oct 2019 09:20:59 +0000
Message-ID: <71494.rc336914399@nixpkgs.nixlore.dev>
In-Reply-To: <71494.patch.5feacc97108f@nixpkgs.nixlore.dev>
References: <71494@nixpkgs.nixlore.dev> <71494.patch.5feacc97108f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71494#discussion_r336914399
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/clfft/default.nix b/pkgs/development/libraries/clfft/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    description = "Library containing FFT functions written in OpenCL";
> +    longDescription = ''
> +      clFFT is a software library containing FFT functions written in OpenCL.
> +      In addition to GPU devices, the library also supports running on CPU devices to facilitate debugging and heterogeneous programming.
> +    '';
> +    license = licenses.asl20;
> +    homepage = "http://clmathlibraries.github.io/clFFT/";
> +    platforms = platforms.linux;

It seems to fail on aarch64 because of upstream build options specific to x86. So let's restrict it to :
```suggestion
    platforms = [ "i686-linux" "x86_64-linux" ];
```
