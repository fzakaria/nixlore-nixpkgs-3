From: "MasseGuillaume" <MasseGuillaume@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Popcorn time changed their package format / download source
Date: Mon, 13 Jul 2015 19:35:42 +0000
Message-ID: <8800.c121032991@nixpkgs.nixlore.dev>
In-Reply-To: <8800@nixpkgs.nixlore.dev>
References: <8800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8800#issuecomment-121032991
X-GitHub-Login: MasseGuillaume
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I updated your branch to 0.8.3-0: https://github.com/MasseGuillaume/nixpkgs/commit/fdbf4c9a6c9968e20f9bf92c5997925499a69406

Two main issues

video js: No compatible source was found for this video

```
[20114:0713/154846:INFO:CONSOLE(43)] ""[%cINFO%c] Watching:" "color: blue;" "color: black;" "Home"", source: app://host/src/app/app.js (43)
[20114:0713/154846:INFO:CONSOLE(53)] ""%c[%cERROR%c] TypeError: Cannot call method 'off' of undefined" "color: black;" "color: red;" "color: black;" "TypeError: Cannot call method 'off' of undefined\n    at Backbone.Marionette.ItemView.extend.onShow (app://host/src/app/lib/views/player/player.js:208:30)\n    at Object.eval [as _triggerMethod] (app://host/src/app/vendor/marionette/lib/backbone.marionette.js:685:25)\n    at Marionette.View.Backbone.View.extend.triggerMethod (app://host/src/app/vendor/marionette/lib/backbone.marionette.js:1910:28)\n    at Object.Marionette.triggerMethodOn (app://host/src/app/vendor/marionette/lib/backbone.marionette.js:721:16)\n    at Marionette.Region.Marionette.Object.extend.show (app://host/src/app/vendor/marionette/lib/backbone.marionette.js:1182:20)\n    at Backbone.Marionette.LayoutView.extend.showPlayer (app://host/src/app/lib/views/main_window.js:456:25)\n    at executeBound (/tmp/node_modules/underscore/underscore.js:701:67)\n    at bound (/tmp/node_modules/underscore/underscore.js:716:14)\n    at triggerEvents (app://host/src/app/vendor/backbone/backbone.js:352:57)\n    at triggerApi (app://host/src/app/vendor/backbone/backbone.js:339:19)"", source: app://host/src/app/app.js (53)
[20114:0713/154846:INFO:CONSOLE(208)] "Uncaught TypeError: Cannot call method 'off' of undefined", source: app://host/src/app/lib/views/player/player.js (208)
[20114:0713/154846:INFO:CONSOLE(1409)] ""VIDEOJS:" "ERROR:" "(CODE:4 MEDIA_ERR_SRC_NOT_SUPPORTED)" "No compatible source was found for this video." {"code":4,"message":"No compatible source was found for this video."}", source: app://host/src/app/vendor/video.js/dist/video-js/video.dev.js (1409)
```

The TV series tab does not work anymore ([probably a bug in their code](https://git.popcorntime.io/popcorntime/desktop/issues/881)):

```
[16938:0713/153446:INFO:CONSOLE(0)] "body.scrollTop is deprecated in strict mode. Please use 'documentElement.scrollTop' if in strict mode and 'body.scrollTop' only if in quirks mode.", source:  (0)
[16938:0713/153446:INFO:CONSOLE(43)] ""[%cINFO%c] Spawning new provider" "color: blue;" "color: black;" "TVApi"", source: app://host/src/app/app.js (43)
[16938:0713/153446:INFO:CONSOLE(53)] ""%c[%cERROR%c] SyntaxError: Use of const in strict mode." "color: black;" "color: red;" "color: black;" "SyntaxError: Use of const in strict mode.\n    at exports.runInThisContext (vm.js:69:16)\n    at Module._compile (module.js:435:25)\n    at Object.Module._extensions..js (module.js:470:10)\n    at Module.load (module.js:352:32)\n    at Function.Module._load (module.js:308:12)\n    at Module.require (module.js:360:17)\n    at require (module.js:376:17)\n    at window.require (eval at undefined, \u003Canonymous\u003E:1:112)\n    at new TVApi (app://host/src/app/lib/providers/tvapi.js:10:22)\n    at Object.getProvider [as get] (app://host/src/app/lib/providers/generic.js:57:23)"", source: app://host/src/app/app.js (53)
[16938:0713/153446:INFO:CONSOLE(69)] "Uncaught SyntaxError: Use of const in strict mode.", source: vm.js (69)
```
