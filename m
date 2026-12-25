From: "bodharma" <bodharma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ipfs-cluster: use Go 1.26 and start initialization with multi-user.target
Date: Fri, 25 Dec 2026 13:17:00 +0000
Message-ID: <606178.c8067261250@nixpkgs.nixlore.dev>
In-Reply-To: <606178@nixpkgs.nixlore.dev>
References: <606178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606178#issuecomment-8067261250
X-GitHub-Login: bodharma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261225131700.TXbSnNIIlW7BnP-WW8KJPINBQ_D616YWx5oGiflKyNc@z>

Thanks for looking and for opening the upstream issue. I agree, Go 1.26 is simpler. I switched the package to buildGo126Module and dropped all the patches. The PR template is back too.

To answer your question about the other two patches:
- The header one only changed tests. Go 1.27 limits the number of header values, and the tests were hitting that instead of the size limit they check.
- The gorpc one was for TestAddOnePeerFails, which hung on my machine until the 10 minute timeout. It also hung with Go 1.26, so it's a separate bug from the build failure. It passed on Hydra with 1.26, so I skip that test here and can report the bug to go-libp2p-gorpc.
