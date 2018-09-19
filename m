From: "azazel75" <azazel75@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Slimserver service in 18.09 fails to start
Date: Wed, 19 Sep 2018 11:08:43 +0000
Message-ID: <46813.c422760019@nixpkgs.nixlore.dev>
In-Reply-To: <46813@nixpkgs.nixlore.dev>
References: <46813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46813#issuecomment-422760019
X-GitHub-Login: azazel75
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

mmm... It's probably unrelated, but now I got this traceback in the log:

```
 Slim::Display::Display::string (888) Error: missing string PLUGIN_EXTENDED_BROWSEMODES_COMPOSERS
 Slim::Display::Display::string (888) Backtrace:
   frame 0: Slim::Utils::Log::logBacktrace (/nix/store/qdach7vgfz3m3ppr3kw8q60nbxka6xyr-perl5.28.0-slimserver-7.9.1/Slim/Display/Display.pm line 888)
   frame 1: Slim::Display::Display::string (/nix/store/qdach7vgfz3m3ppr3kw8q60nbxka6xyr-perl5.28.0-slimserver-7.9.1/Slim/Player/Player.pm line 193)
   frame 2: Slim::Player::Player::string (/nix/store/qdach7vgfz3m3ppr3kw8q60nbxka6xyr-perl5.28.0-slimserver-7.9.1/Slim/Control/Jive.pm line 3065)
   frame 3: Slim::Control::Jive::_localizeMenuItemText (/nix/store/qdach7vgfz3m3ppr3kw8q60nbxka6xyr-perl5.28.0-slimserver-7.9.1/Slim/Control/Jive.pm line 1969)
   frame 4: Slim::Control::Jive::_notifyJive (/nix/store/qdach7vgfz3m3ppr3kw8q60nbxka6xyr-perl5.28.0-slimserver-7.9.1/Slim/Control/Jive.pm line 2356)
   frame 5: Slim::Control::Jive::myMusicMenu (/nix/store/qdach7vgfz3m3ppr3kw8q60nbxka6xyr-perl5.28.0-slimserver-7.9.1/Slim/Control/Jive.pm line 168)
   frame 6: Slim::Control::Jive::libraryChanged (/nix/store/qdach7vgfz3m3ppr3kw8q60nbxka6xyr-perl5.28.0-slimserver-7.9.1/Slim/Menu/BrowseLibrary.pm line 438)
   frame 7: Slim::Menu::BrowseLibrary::_libraryChanged (/nix/store/qdach7vgfz3m3ppr3kw8q60nbxka6xyr-perl5.28.0-slimserver-7.9.1/Slim/Menu/BrowseLibrary.pm line 486)
   frame 8: Slim::Menu::BrowseLibrary::_handleMenuChanges (/nix/store/qdach7vgfz3m3ppr3kw8q60nbxka6xyr-perl5.28.0-slimserver-7.9.1/Slim/Utils/Timers.pm line 266)
   frame 9: (eval) (/nix/store/qdach7vgfz3m3ppr3kw8q60nbxka6xyr-perl5.28.0-slimserver-7.9.1/Slim/Utils/Timers.pm line 266)
   frame 10: Slim::Utils::Timers::__ANON__ (/nix/store/qdach7vgfz3m3ppr3kw8q60nbxka6xyr-perl5.28.0-slimserver-7.9.1/Slim/Networking/IO/Select.pm line 168)
   frame 11: (eval) (/nix/store/qdach7vgfz3m3ppr3kw8q60nbxka6xyr-perl5.28.0-slimserver-7.9.1/Slim/Networking/IO/Select.pm line 168)
   frame 12: Slim::Networking::IO::Select::loop (/nix/store/qdach7vgfz3m3ppr3kw8q60nbxka6xyr-perl5.28.0-slimserver-7.9.1/.slimserver.pl-wrapped line 740)
   frame 13: main::idleStreams (/nix/store/qdach7vgfz3m3ppr3kw8q60nbxka6xyr-perl5.28.0-slimserver-7.9.1/Slim/Utils/Strings.pm line 257)
   frame 14: Slim::Utils::Strings::loadAdditional (/nix/store/qdach7vgfz3m3ppr3kw8q60nbxka6xyr-perl5.28.0-slimserver-7.9.1/Slim/Display/Display.pm line 880)
   frame 15: Slim::Display::Display::string (/nix/store/qdach7vgfz3m3ppr3kw8q60nbxka6xyr-perl5.28.0-slimserver-7.9.1/Slim/Player/Player.pm line 193)
   frame 16: Slim::Player::Player::string (/nix/store/qdach7vgfz3m3ppr3kw8q60nbxka6xyr-perl5.28.0-slimserver-7.9.1/Slim/Control/Jive.pm line 2254)
   frame 17: Slim::Control::Jive::playerPower (/nix/store/qdach7vgfz3m3ppr3kw8q60nbxka6xyr-perl5.28.0-slimserver-7.9.1/Slim/Control/Commands.pm line 2504)
   frame 18: Slim::Control::Commands::powerCommand (/nix/store/qdach7vgfz3m3ppr3kw8q60nbxka6xyr-perl5.28.0-slimserver-7.9.1/Slim/Control/Request.pm line 1883)
   frame 19: (eval) (/nix/store/qdach7vgfz3m3ppr3kw8q60nbxka6xyr-perl5.28.0-slimserver-7.9.1/Slim/Control/Request.pm line 1883)
   frame 20: Slim::Control::Request::execute (/nix/store/qdach7vgfz3m3ppr3kw8q60nbxka6xyr-perl5.28.0-slimserver-7.9.1/Slim/Web/Cometd.pm line 871)
   frame 21: Slim::Web::Cometd::handleRequest (/nix/store/qdach7vgfz3m3ppr3kw8q60nbxka6xyr-perl5.28.0-slimserver-7.9.1/Slim/Web/Cometd.pm line 534)
   frame 22: Slim::Web::Cometd::handler (/nix/store/qdach7vgfz3m3ppr3kw8q60nbxka6xyr-perl5.28.0-slimserver-7.9.1/Slim/Web/Cometd.pm line 113)
   frame 23: Slim::Web::Cometd::webHandler (/nix/store/qdach7vgfz3m3ppr3kw8q60nbxka6xyr-perl5.28.0-slimserver-7.9.1/Slim/Web/HTTP.pm line 465)
   frame 24: Slim::Web::HTTP::processHTTP (/nix/store/qdach7vgfz3m3ppr3kw8q60nbxka6xyr-perl5.28.0-slimserver-7.9.1/Slim/Networking/IO/Select.pm line 123)
   frame 25: (eval) (/nix/store/qdach7vgfz3m3ppr3kw8q60nbxka6xyr-perl5.28.0-slimserver-7.9.1/Slim/Networking/IO/Select.pm line 119)
   frame 26: Slim::Networking::IO::Select::__ANON__ (/nix/store/qdach7vgfz3m3ppr3kw8q60nbxka6xyr-perl5.28.0-slimserver-7.9.1/Slim/Networking/IO/Select.pm line 168)
   frame 27: (eval) (/nix/store/qdach7vgfz3m3ppr3kw8q60nbxka6xyr-perl5.28.0-slimserver-7.9.1/Slim/Networking/IO/Select.pm line 168)
   frame 28: Slim::Networking::IO::Select::loop (/nix/store/qdach7vgfz3m3ppr3kw8q60nbxka6xyr-perl5.28.0-slimserver-7.9.1/.slimserver.pl-wrapped line 727)
   frame 29: main::idle (/nix/store/qdach7vgfz3m3ppr3kw8q60nbxka6xyr-perl5.28.0-slimserver-7.9.1/.slimserver.pl-wrapped line 677)
   frame 30: main::main (/nix/store/qdach7vgfz3m3ppr3kw8q60nbxka6xyr-perl5.28.0-slimserver-7.9.1/.slimserver.pl-wrapped line 1213)
```

I've setup an additional index "composers"... and now it's complaining about that? Wtf... i'm really a newbie when it comes to perl... Any idea?
