From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockertools buildImage: support new-style image specs
Date: Wed, 05 Dec 2018 14:32:00 +0000
Message-ID: <51528.r181783867@nixpkgs.nixlore.dev>
In-Reply-To: <51528@nixpkgs.nixlore.dev>
References: <51528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51528#pullrequestreview-181783867
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM.

FYI, even for "layered" images, I think (not entirely sure) you could generate the old style format. I think in your description, your are forgotten an indirection which is the layer directory: a identical layer could exists in different "layer directory", each of these "layer directories" having its own local configuration. This layer configuration would be created at image creation time, when layers order is known. 
But this is not really important since this format is deprecated:/

Reviewed-by: nlewo <nlewo@users.noreply.github.com>
