From: "coroa" <coroa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add quodlibet-2.5: GTK+ based music player written in Python
Date: Sat, 18 May 2013 12:02:33 +0000
Message-ID: <481.c18099752@nixpkgs.nixlore.dev>
In-Reply-To: <481@nixpkgs.nixlore.dev>
References: <481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481#issuecomment-18099752
X-GitHub-Login: coroa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcuncat : @Phreedom : sorry, but that doesn't quite answer my question. to go into further detail: i understood from phreedom and the corresponding discussion on the mailinglist (thread:env vars glue), that there are basically 2 approaches for multimedia apps based on gstreamer:

the first one would be to just relie on the env vars being set correctly.

the second one, which this pull request originally proposed is to wrap the multimedia app to set up the env vars so they point to specific versions of the multimedia plugins. this is not a bad approach per se. but a better implementation of this approach would be a nix function that takes a nix expression, which implements the unwrapped application from approach one, and wraps it automatically to return a nix expression for &lt;application&gt;_wrapped. like this it is easier for the user to decide if he wants to take care of the multimedia plugins on his own and it is also easier then to override the wrapping parameters.

i don't feel like being able to properly take care of approach 2 at my current level. so i want to implement just approach 1, the no-wrapper-approach.

basically this means stripping the postBuild = ''' ... wrapProgram ...''' lines from my commit. the only thing which i don't like then, is that, if a nix user then installs quodlibet by calling nix-env -i quodlibet, quodlibet will only work properly if the user has either also called nix-env -i gst-plugins-{base,good,ugly} or even added these to his configuration.nix's systemPackages. isn't it somehow possible, that the quodlibet expression requires gst-plugins-\* to be installed and available in the environment?

sorry for the rather long introduction to my probably simple question. (hint: "no" is a perfectly valid, but unfortunate answer).
