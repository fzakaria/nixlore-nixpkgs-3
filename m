From: "johnramsden" <johnramsden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot link to binary
Date: Sun, 30 Apr 2017 01:28:34 +0000
Message-ID: <25284.c298204970@nixpkgs.nixlore.dev>
In-Reply-To: <25284@nixpkgs.nixlore.dev>
References: <25284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25284#issuecomment-298204970
X-GitHub-Login: johnramsden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, Now Nylas-Mail does start running but unfortunately because I'm using KDE, and I don't have gnome-keyring setup, the application complains that it can't store my password securely. I tried enabling gnome keyring and starting it in pam with:
```
gnome3.gnome-keyring.enable = true;
pam.services = [
      { name = "gnome_keyring";
        text = ''
          auth     optional    ${pkgs.gnome3.gnome_keyring}/lib/security/pam_gnome_keyring.so
          session  optional    ${pkgs.gnome3.gnome_keyring}/lib/security/pam_gnome_keyring.so auto_start

          password	optional	${pkgs.gnome3.gnome_keyring}/lib/security/pam_gnome_keyring.so
        '';
      }
    ];
```
Unfortunately this didn't seem to make a difference.

Here's the error that gets spit out when it tells me I can't store my passwords securely.
```
** Message: secret service operation failed: Type of message, '(a{sv})', does not match expected type '(a{sv}s)'
{ Error: Password Management Error: We couldn't store your password securely! For more information, visit https://support.nylas.com/hc/en-us/articles/223790028
    at KeyManager._try (/src/key-manager.es6:70:30)
    at KeyManager.deletePassword (/src/key-manager.es6:36:10)
    at /src/flux/stores/identity-store.es6:92:18
    at next (<anonymous>)
    at step (/src/flux/stores/identity-store.es6:11:1)
    at Promise._execute (/nix/store/q23wkh2cg9489a70127xg05510awcr3z-packaged-nylas-mail-2.0.16/share/nylas-mail/resources/app.asar/node_modules/bluebird/js/release/debuggability.js:300:9)
    at Promise._resolveFromExecutor (/nix/store/q23wkh2cg9489a70127xg05510awcr3z-packaged-nylas-mail-2.0.16/share/nylas-mail/resources/app.asar/node_modules/bluebird/js/release/promise.js:481:18)
    at new Promise (/nix/store/q23wkh2cg9489a70127xg05510awcr3z-packaged-nylas-mail-2.0.16/share/nylas-mail/resources/app.asar/node_modules/bluebird/js/release/promise.js:77:14)
    at /src/flux/stores/identity-store.es6:11:1
    at IdentityStore.<anonymous> (/src/flux/stores/identity-store.es6:124:16)
    at next (<anonymous>)
    at step (/src/flux/stores/identity-store.es6:11:1)
    at Promise._execute (/nix/store/q23wkh2cg9489a70127xg05510awcr3z-packaged-nylas-mail-2.0.16/share/nylas-mail/resources/app.asar/node_modules/bluebird/js/release/debuggability.js:300:9)
    at Promise._resolveFromExecutor (/nix/store/q23wkh2cg9489a70127xg05510awcr3z-packaged-nylas-mail-2.0.16/share/nylas-mail/resources/app.asar/node_modules/bluebird/js/release/promise.js:481:18)
    at new Promise (/nix/store/q23wkh2cg9489a70127xg05510awcr3z-packaged-nylas-mail-2.0.16/share/nylas-mail/resources/app.asar/node_modules/bluebird/js/release/promise.js:77:14)
    at IdentityStore._onLogoutNylasIdentity (/src/flux/stores/identity-store.es6:11:1)
    at EventEmitter.eventHandler (/nix/store/q23wkh2cg9489a70127xg05510awcr3z-packaged-nylas-mail-2.0.16/share/nylas-mail/resources/app.asar/node_modules/reflux/src/PublisherMethods.js:36:22)
    at EventEmitter.emit (/nix/store/q23wkh2cg9489a70127xg05510awcr3z-packaged-nylas-mail-2.0.16/share/nylas-mail/resources/app.asar/node_modules/eventemitter3/index.js:72:35)
    at Function.trigger (/nix/store/q23wkh2cg9489a70127xg05510awcr3z-packaged-nylas-mail-2.0.16/share/nylas-mail/resources/app.asar/node_modules/reflux/src/PublisherMethods.js:52:26)
    at Function.functor [as logoutNylasIdentity] (/nix/store/q23wkh2cg9489a70127xg05510awcr3z-packaged-nylas-mail-2.0.16/share/nylas-mail/resources/app.asar/node_modules/reflux/src/createAction.js:32:56)
    at NylasAPIRequest._defaultAuth (/src/flux/nylas-api-request.es6:154:19)
    at /src/flux/nylas-api-request.es6:35:53
    at next (<anonymous>)
    at step (/src/flux/nylas-api-request.es6:7:1)
    at Promise._execute (/nix/store/q23wkh2cg9489a70127xg05510awcr3z-packaged-nylas-mail-2.0.16/share/nylas-mail/resources/app.asar/node_modules/bluebird/js/release/debuggability.js:300:9)
    at Promise._resolveFromExecutor (/nix/store/q23wkh2cg9489a70127xg05510awcr3z-packaged-nylas-mail-2.0.16/share/nylas-mail/resources/app.asar/node_modules/bluebird/js/release/promise.js:481:18)
    at new Promise (/nix/store/q23wkh2cg9489a70127xg05510awcr3z-packaged-nylas-mail-2.0.16/share/nylas-mail/resources/app.asar/node_modules/bluebird/js/release/promise.js:77:14)
    at /src/flux/nylas-api-request.es6:7:1
    at ContactRankingsCache.fetchData.callback [as fetchData] (/internal_packages/contact-rankings/lib/contact-rankings-cache.es6:47:13)
    at ContactRankingsCache.RefreshingJSONCache.refresh (/internal_packages/contact-rankings/lib/refreshing-json-cache.coffee:43:6)
    at /internal_packages/contact-rankings/lib/refreshing-json-cache.coffee:1:1
  message: 'Password Management Error: We couldn\'t store your password securely! For more information, visit https://support.nylas.com/hc/en-us/articles/223790028' } {}
{ Error
    at new APIError (/src/flux/errors.es6:57:19)
    at NylasAPIRequest._defaultAuth (/src/flux/nylas-api-request.es6:170:13)
    at /src/flux/nylas-api-request.es6:35:53
    at next (<anonymous>)
    at step (/src/flux/nylas-api-request.es6:7:1)
    at Promise._execute (/nix/store/q23wkh2cg9489a70127xg05510awcr3z-packaged-nylas-mail-2.0.16/share/nylas-mail/resources/app.asar/node_modules/bluebird/js/release/debuggability.js:300:9)
    at Promise._resolveFromExecutor (/nix/store/q23wkh2cg9489a70127xg05510awcr3z-packaged-nylas-mail-2.0.16/share/nylas-mail/resources/app.asar/node_modules/bluebird/js/release/promise.js:481:18)
    at new Promise (/nix/store/q23wkh2cg9489a70127xg05510awcr3z-packaged-nylas-mail-2.0.16/share/nylas-mail/resources/app.asar/node_modules/bluebird/js/release/promise.js:77:14)
    at /src/flux/nylas-api-request.es6:7:1
    at ContactRankingsCache.fetchData.callback [as fetchData] (/internal_packages/contact-rankings/lib/contact-rankings-cache.es6:47:13)
    at ContactRankingsCache.RefreshingJSONCache.refresh (/internal_packages/contact-rankings/lib/refreshing-json-cache.coffee:43:6)
    at /internal_packages/contact-rankings/lib/refreshing-json-cache.coffee:1:1
  name: 'APIError',
  error: 
   { stack: 'Error: No Identity\n    at NylasAPIRequest._defaultAuth (/src/flux/nylas-api-request.es6:156:15)\n    at /src/flux/nylas-api-request.es6:35:53\n    at next (<anonymous>)\n    at step (/src/flux/nylas-api-request.es6:7:1)\n    at Promise._execute (/nix/store/q23wkh2cg9489a70127xg05510awcr3z-packaged-nylas-mail-2.0.16/share/nylas-mail/resources/app.asar/node_modules/bluebird/js/release/debuggability.js:300:9)\n    at Promise._resolveFromExecutor (/nix/store/q23wkh2cg9489a70127xg05510awcr3z-packaged-nylas-mail-2.0.16/share/nylas-mail/resources/app.asar/node_modules/bluebird/js/release/promise.js:481:18)\n    at new Promise (/nix/store/q23wkh2cg9489a70127xg05510awcr3z-packaged-nylas-mail-2.0.16/share/nylas-mail/resources/app.asar/node_modules/bluebird/js/release/promise.js:77:14)\n    at /src/flux/nylas-api-request.es6:7:1\n    at ContactRankingsCache.fetchData.callback [as fetchData] (/internal_packages/contact-rankings/lib/contact-rankings-cache.es6:47:13)\n    at ContactRankingsCache.RefreshingJSONCache.refresh (/internal_packages/contact-rankings/lib/refreshing-json-cache.coffee:43:6)\n    at /internal_packages/contact-rankings/lib/refreshing-json-cache.coffee:1:1',
     message: 'No Identity' },
  requestOptions: null,
  statusCode: 400,
  message: 'No Identity',
  errorType: null } {}
```
