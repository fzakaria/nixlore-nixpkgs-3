From: "GlennS" <GlennS@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] linode-api: init at 4.1.1b2
Date: Tue, 25 Jul 2017 12:33:39 +0000
Message-ID: <27544.c317723175@nixpkgs.nixlore.dev>
In-Reply-To: <27544@nixpkgs.nixlore.dev>
References: <27544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27544#issuecomment-317723175
X-GitHub-Login: GlennS
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The LinodeClient class doesn't actually need an OAuth token directly. You can give it a 'Personal Access Token' instead, and it will figure things out from there.

To get this you need to be on the profile section of Linode's new manager https://cloud.linode.com/profile/integrations/tokens

(You can see that there is also a tab for adding applications, which is more appropriate for someone who's using the library to make a web application.)
