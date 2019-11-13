From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rdkafka: 1.2.0 -> 1.2.2
Date: Wed, 13 Nov 2019 19:04:42 +0000
Message-ID: <72562.c553552288@nixpkgs.nixlore.dev>
In-Reply-To: <72562@nixpkgs.nixlore.dev>
References: <72562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72562#issuecomment-553552288
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

v1.2.2 changelog:

> v1.2.2 fixes the producer performance regression introduced in v1.2.1 which may affect high-throughput producer applications.
> 
> Fixes
> 
> * Fix producer insert msgq regression in v1.2.1 
> * Upgrade builtin lz4 to 1.9.2 (CVE-2019-17543)
> * Don't trigger error when broker hostname changes
> * Less strict message.max.bytes check for individual messages
> * Don't call timespec_get() on OSX (since it was removed in recent XCode)
> * configure: add --runstatedir for compatibility with autoconf
> * LZ4 is available from ProduceRequest 0, not 3
> * Address 12 code issues identified by Coverity static code analysis
> 
> Enhancements
> 
> * Add warnings for inconsistent security configuration.
> * Optimizations to hdr histogram (stats) rollover.
> * Reorganized examples and added a cleaner consumer example, added minimal C++ producer example.
> * Print compression type per message-set when debug=msg
