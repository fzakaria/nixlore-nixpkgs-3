From: "ragnard" <ragnard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] soapyrtlsdr: init at 0.2.5
Date: Thu, 06 Dec 2018 18:01:47 +0000
Message-ID: <51580.c444968766@nixpkgs.nixlore.dev>
In-Reply-To: <51580@nixpkgs.nixlore.dev>
References: <51580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51580#issuecomment-444968766
X-GitHub-Login: ragnard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @markuskowa, thanks for taking a look at this PR.

I have a RTL2832U stick (RTL-SDR v3) and I've tried it successfully with that.

SoapySDRUtil gives the following output:

```
$ ./bin/SoapySDRUtil --find
######################################################
##     Soapy SDR -- the SDR abstraction library     ##
######################################################

[INFO] [UHD] linux; GNU C++ version 7.3.0; Boost_106700; UHD_3.12.0.0-0-unknown
Found Rafael Micro R820T tuner
Found device 0
  available = Yes
  driver = rtlsdr
  label = Generic RTL2832U OEM :: 00000001
  manufacturer = Realtek
  product = RTL2838UHIDIR
  rtl = 0
  serial = 00000001
  tuner = Rafael Micro R820T
```

I also have a working nix build for CubicSDR (which is why I need soapyrtlsdr) and that works fine with my stick through SoapySDR.
