From: "Mathnerd314" <Mathnerd314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging up libpostal
Date: Mon, 09 Apr 2018 18:12:03 +0000
Message-ID: <38024.c379843745@nixpkgs.nixlore.dev>
In-Reply-To: <38024@nixpkgs.nixlore.dev>
References: <38024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38024#issuecomment-379843745
X-GitHub-Login: Mathnerd314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In theory the location is configurable at both build time and runtime. [libpostal_setup_datadir](https://github.com/openvenues/libpostal/blob/50cf14846c6747408ec86ca62d1dfb9b00585743/src/libpostal.c#L1076) will use the path configured as datadir if passed NULL and otherwise use whatever string is passed. 

But in practice it seems it's really the build-time path that matters, there's a method libpostal_setup that calls libpostal_setup_data(NULL) and this is the method used by e.g. [the Python bindings](https://github.com/openvenues/pypostal/blob/master/postal/pydedupe.c#L529).

The libpostal data files aren't really mutable though; there's only one recent released version and the code opens them read-only. I'd package the data files as a fixed-output derivation that runs the downloader script. Then the data dir can be configured as that output path.
