From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Document usage and purpose of (propagated)nativeBuildInputs in nixpkgs manual
Date: Thu, 09 Mar 2017 15:05:48 +0000
Message-ID: <1915.c285376405@nixpkgs.nixlore.dev>
In-Reply-To: <1915@nixpkgs.nixlore.dev>
References: <1915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1915#issuecomment-285376405
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Profpatsch : I agree with this understanding of native and propagated. My setting however is a bit different than you describe. I want to build a c++ only library that uses a python script during the checkphase. Should python be a native input or not? I would think that it should be not native, as the python script must be run on the same architecture as the built library to be anke to test it. However it is not an actual runtime dependency as after the checkphase python doesnt matter anymore.
