From: "coreyoconnor" <coreyoconnor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Jenkins plugins should be copied as .jpi
Date: Thu, 01 Aug 2019 02:26:01 +0000
Message-ID: <65580.c517092777@nixpkgs.nixlore.dev>
In-Reply-To: <65580@nixpkgs.nixlore.dev>
References: <65580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65580#issuecomment-517092777
X-GitHub-Login: coreyoconnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is safe. The extension is indeed a rename and jenkins should load either `jpi` or `hpi` equivalently. It is odd that you ran into an issue tho. Any particular plugins?

For reference, jenkins normalizes to `jpi` when copying:

* https://github.com/jenkinsci/jenkins/blob/701d00c9ed7dec35147cee1ea3ac50fe57b5b721/core/src/main/java/hudson/PluginManager.java#L1039
