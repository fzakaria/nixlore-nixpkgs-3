From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] open-vm-tools: Add kernel modules for shared folders support
Date: Wed, 27 May 2015 15:30:05 +0000
Message-ID: <8004.c105960226@nixpkgs.nixlore.dev>
In-Reply-To: <8004@nixpkgs.nixlore.dev>
References: <8004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8004#issuecomment-105960226
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for doing this so quickly! My main puzzlement is that it seems odd to have two packages building from the same source tree, one disabling what the other enables. I know you're already sharing the `.src` and `.buildInputs` attributes, but can the two package expressions be unified to the point of just passing in a boolean for whether you want the kernel modules or not? That seems a bit cleaner. Or alternately, is there any downside to always building the kernel modules? I suppose they only really apply to linux guests, and conceivably the rest of the expression could work on other OSes?
