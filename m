From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix xorgserver / xquartz on darwin
Date: Thu, 05 Feb 2015 10:10:49 +0000
Message-ID: <6160.c73022790@nixpkgs.nixlore.dev>
In-Reply-To: <6160@nixpkgs.nixlore.dev>
References: <6160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6160#issuecomment-73022790
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks on Linux, already in evaluation stage (because of buildInputs being null). Besides, it's strange to overwrite the original build inputs and re-add them afterwards. Amended now and building on Linux; I don't think it should break on Darwin, but I have no means to test it.
