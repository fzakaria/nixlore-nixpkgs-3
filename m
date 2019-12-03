From: "MarcWeber" <MarcWeber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Decide on a single vim plugin infrastructure
Date: Tue, 03 Dec 2019 23:11:15 +0000
Message-ID: <56338.c561399275@nixpkgs.nixlore.dev>
In-Reply-To: <56338@nixpkgs.nixlore.dev>
References: <56338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56338#issuecomment-561399275
X-GitHub-Login: MarcWeber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To be honest 'the one solution rules everything' does not work for Vim I think. Because there is also vundle, neobundle and many more. Trivial plugins work with all anyway. Maybe its also ok to accept that you cannot be perfect - sry.
VAM lost against vundle in popularity.
Also Vim (neovim) raise questions such as what plugin language to use.
There are more questions such as 'what plugin systems to push providing completions'
.. so many more questions. It depends on community or authors what they knew best.

So maybe rather than focusing one plugin manager we could also focus on standards.
Eg only add plugins which work with all :) Because in the end plugins are let rtp+= ... and that's it (in theory). In reality you get conflicts to to loading order etc.

Also how to ship depending codes. Old and famous tlib etc etc etc... Saying there are no dependencies just doesn't match the reality. If you remove dependencies you'll end up somebody asking for it again.

Anyway: VAM has a small core. VAM can install additional plugins outside of nix later using :VAMActivate. Those are uniq features of the implementations. I also have to admit that I don't even know about status of maintainance of vim-pi neither do I have much time to spend on it because I think all the problems must be solved on different level but I don't have the resources to even think about doing it.

Also words like "I noticed that plugin dependencies simply did not work with the native vim plugin manager. It simply was not implemented, which was surprising." found here https://github.com/NixOS/nixpkgs/pull/52767 well its the default behavior of VAM. But VAM allows to activate plugins lazily to reduce startup time. Eg if you open .php only then load the php plugins (people found multiple levels / implementations) to do so. I don't say VAM is close to being best. eg it doesn't care about stub commands. I think we had a sample implementation.

Summing up: Most plugins installed as only plugin should work with most managers. Otherwise the plugin broken. Focusing on one manager I think is not going to fix much.

Accepting some breakage eg (#broken-with-vam) like comments might help maintaining the plugins.

I tried making a complete list and differences of plugins once:
http://vim-wiki.mawercer.de/wiki/topic/vim%20plugin%20managment.html
-> but ... you see it .. its pointless to some degree because there are too many and due to how the community is (not) managed this will continue to happen.

vim.org does not even have a main wiki page where you could talk about such.

Words like "If we drop 2 out of 4 plugin implementations, we can half the test matrix." see above just say "I don't understand what a Vim plugin is at all" .. because a vim plugin should be working with most managers. Period. 

I think that starting up time today matters less than 5-10 years ago. I agree. So people using rtp manipulation (vinalla vim) might not even understand the needs of the past today.
But even 100ms for each git commit you do in your lifetime might sum up..

I started VAM. I wrote the initial nix code. I also assume that most don't know that Vim's core is broken. Eg viml code can be interrupted at any stage when you resize the window. I sent the proof to the vim or vim-dev mailiglist long ago. There is nothing you can do about it but swich to neovim. There are more 'race conditions like this' Vim still happens to work good enough in most everyday cases.

Thus only try to be 'good enough'. Many packages break regularly on updates. Why ? Because waiting for all updates might be the bigger problem because *most* users will not care about random games... This applies to vim plugins as well. What is good enough is debatable again.
