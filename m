From: "yuchangyuan" <yuchangyuan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cache.nixos.org download speed is unacceptable in China after switch to fastly
Date: Fri, 23 Aug 2019 12:24:50 +0000
Message-ID: <67082.c524295733@nixpkgs.nixlore.dev>
In-Reply-To: <67082@nixpkgs.nixlore.dev>
References: <67082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67082#issuecomment-524295733
X-GitHub-Login: yuchangyuan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After some test with mtr, I find IP give by default DNS will have a high packet loss rate, which cause low tcp speed. and I also guess that all IP address of cache.nixos.org will have form of 151.101.xxx.271, where xxx is from 0 to 254.

And I try to run mtr with all these IPs, and find some IP with low packet loss rate and relative low latency, and add an entry to /etc/hosts, the I get a download speed higher than 1MB/s.
