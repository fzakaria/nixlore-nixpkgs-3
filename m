From: "emorikawa" <emorikawa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Set zip_safe to false for python to avoid: "ZIP does not support timestamps before 1980"
Date: Thu, 06 Jul 2017 21:17:46 +0000
Message-ID: <270.c313522024@nixpkgs.nixlore.dev>
In-Reply-To: <270@nixpkgs.nixlore.dev>
References: <270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/270#issuecomment-313522024
X-GitHub-Login: emorikawa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For those coming in from Google on this error, it's very possible there are in fact files that have corrupt touch dates older than 1980. This raises when the `mtime` of a file in the packaging tree is older than 1980. This even happened for me when zip_safe was set to `False`

You can see if you have any of these files with: `find . -mtime +13700 -ls`

In my case, there were uglify.js node_modules with corrupt dates that I simply needed to exclude through my Manifest.in. Also see https://github.com/aws/aws-cli/issues/2639
