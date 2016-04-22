From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] facetimehd: Only unload module if it is loaded
Date: Fri, 22 Apr 2016 03:00:03 +0000
Message-ID: <14883.c213223307@nixpkgs.nixlore.dev>
In-Reply-To: <14883@nixpkgs.nixlore.dev>
References: <14883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14883#issuecomment-213223307
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Re: legitimate failures. With `|| true` errors are still logged so that the user can deal with them. Not sure if there are any errors that could occur while unloading a module that would be worth stopping the entire chain of powerDown commands? The worst that can happen is that the module is in use, right?

EDIT: this doesn't matter, just an idle thought
