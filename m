From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] soapysdr: fix modules-directory for extraPackages
Date: Mon, 07 Jan 2019 12:23:03 +0000
Message-ID: <53051.c451918263@nixpkgs.nixlore.dev>
In-Reply-To: <53051@nixpkgs.nixlore.dev>
References: <53051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53051#issuecomment-451918263
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for cleaning it up. Maybe a short clarification on why we have this mess with wrapping and module paths:

>without wrapping SoapySDRServer running it wont find my limesdr.
when i export SOAPY_SDR_ROOT first it can find it, even without it being wrapped.
which kind of contradicts SOAPY_SDR_ROOT being set at compile-time. but it obviously gets set at compile-time, either defaulting to CMAKE_INSTALL_PREFIX or by being set explicitly with cmakeFlags (which i tried, but doesn't make any difference).

As I said above it is a chicken-egg problem. The final package is build in 3 steps:
1. We build the naked `soapysdr` library. That one does not know anything about the modules/drivers
2. We build all modules against `soapysdr` from step 1. The `soapyremote` module provides a driver but also the utility program `SoapyRemote`. To be useful it requires other modules but it the `soapysdr` package does not know about the other drivers. Setting `SOAPY_SDR_PLUGIN_PATH`, which points to the modules could make it work in the end.
3. We recompile the library and symlink all the modules in the tree of `soapysdr-with-plugins`. This step is for convenience since `SOAPY_SDR_ROOT` now contains not only the library but also all driver modules. However, `SoapyRemote` is still linked against the old `soapysdr` which does not contain the modules, hence the wrapper with `SOAPY_SDR_PLUGIN_PATH` (setting `SOAPY_SDR_ROOT` at run time to `${soapysdr-with-plugins}` should do the same job).

It is not the most beautiful solution but it gets the job done. I will try to come up with a cleaner solution in a future PR, since the wrapping is only relevant for the remote server.
