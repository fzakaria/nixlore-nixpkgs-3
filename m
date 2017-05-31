From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: RFC: Move databases from /var/db to /var/lib for 17.09
Date: Wed, 31 May 2017 11:28:12 +0000
Message-ID: <26256.c305162818@nixpkgs.nixlore.dev>
In-Reply-To: <26256@nixpkgs.nixlore.dev>
References: <26256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26256#issuecomment-305162818
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra I would not do automatic data migration. Just change the default if the state version is set to 17.09. This is how it is currently done for MySQL and PostgreSQL. See:  #25931 and #25753
