From: "johanot" <johanot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/kubernetes: Bump CoreDNS and Dashboard
Date: Tue, 19 Feb 2019 19:28:07 +0000
Message-ID: <56001.c465275887@nixpkgs.nixlore.dev>
In-Reply-To: <56001@nixpkgs.nixlore.dev>
References: <56001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56001#issuecomment-465275887
X-GitHub-Login: johanot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree with your concerns, but on the other hand I feel that dashboard v1.10.1 by definition has to support k8s 1.13 better than v1.8.3 does (which also has the `x` next to 1.13 by the way). I somehow feel that the `x` is there only to indicate that they can't guarantee everything works. I already tested basic features on the dashboard with the 1.10, 1.13 combination, and it seems to work just fine.

IMHO, either we ship the dashboard as is, while keeping it as updated as possible, or we abandon support for the dashboard alltogether, with reference to the compatibility mismatch. I prefer the former. What do you say? :)
