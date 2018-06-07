From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] [WIP/RFC] make-derivation: default name if pname and version are both set
Date: Thu, 07 Jun 2018 15:00:45 +0000
Message-ID: <41627.c395452820@nixpkgs.nixlore.dev>
In-Reply-To: <41627@nixpkgs.nixlore.dev>
References: <41627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41627#issuecomment-395452820
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

e0d2348 seems to break Python packages, since they define the following:

name: python2.7-Twisted-17.9.0                                                                                                                                                                
pname: Twisted                                                                                                                                                                                 
version: 17.9.0

What should we do with that?

@globin                                              
Edit: adding an explicit exception (`hasPrefix "python" attrs.name`) seems to work, is that the way to go?
