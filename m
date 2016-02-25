From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Update Glibc to 2.23
Date: Thu, 25 Feb 2016 17:59:35 +0000
Message-ID: <13104.c188905120@nixpkgs.nixlore.dev>
In-Reply-To: <13104@nixpkgs.nixlore.dev>
References: <13104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13104#issuecomment-188905120
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ATM it looks most likely that a majority of the new failures was just glibc exposing non-conforming c++ header usage, as only `std::isnan` is normally (guaranteed to be) put into scope. EDIT: that means glibc patches shan't fix it.
