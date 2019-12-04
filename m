From: "mdedetrich" <mdedetrich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nvidia: prime render offload
Date: Wed, 04 Dec 2019 09:17:24 +0000
Message-ID: <66601.c561548877@nixpkgs.nixlore.dev>
In-Reply-To: <66601@nixpkgs.nixlore.dev>
References: <66601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66601#issuecomment-561548877
X-GitHub-Login: mdedetrich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@CMCDragonkai Afaik prime render offload is not the same as optimus. Optimus is just a keyword for the general technology that combines a discrete + dedicated GPU and dynamically processing graphics on the dedicated GPU if there is a lot of load. NixOS supports this now (although there are issues with suspending currently)

Prime Render Offload which is what this PR provides afaik is the ability for the discrete GPU to actually completely power down when its not being used, i.e. using a lot less power. This is very beneficial for laptops for obvious reasons. Note that bumblebee solves the same problem however is not an official NVidia solution, prime render offload is meant to be the official solution.
