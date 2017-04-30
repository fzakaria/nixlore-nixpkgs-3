From: "johnramsden" <johnramsden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot link to binary
Date: Sun, 30 Apr 2017 21:58:58 +0000
Message-ID: <25284.c298260060@nixpkgs.nixlore.dev>
In-Reply-To: <25284@nixpkgs.nixlore.dev>
References: <25284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25284#issuecomment-298260060
X-GitHub-Login: johnramsden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I'm also having [a problem](https://github.com/nylas/nylas-mail/issues/3495) with the plugins not showing up that I  think might be NixOS related. When I enable debugging you can see it's searching for something in the Nix store and being unable to find it. Maybe it's something related to how Nix cleans up the packages?

Here's the error I get logged to the console:
```
"Error: Fetching local packages failed.
    at createProcessError (/src/apm-wrapper.coffee:276:15)
    at /src/apm-wrapper.coffee:284:14
    at Function.module.exports.Emitter.simpleDispatch (/nix/store/xvsmh0ph14zk1jdl422c6bfdrdskqfsr-packaged-nylas-mail-2.0.31/share/nylas-mail/resources/app.asar/node_modules/event-kit/lib/emitter.js:25:14)
    at Emitter.module.exports.Emitter.emit (/nix/store/xvsmh0ph14zk1jdl422c6bfdrdskqfsr-packaged-nylas-mail-2.0.31/share/nylas-mail/resources/app.asar/node_modules/event-kit/lib/emitter.js:125:28)
    at BufferedProcess.module.exports.BufferedProcess.handleError (/src/buffered-process.coffee:238:14)
    at ChildProcess.<anonymous> (/src/buffered-process.coffee:231:38)
    at emitOne (events.js:96:13)
    at ChildProcess.emit (events.js:188:7)
    at Process.ChildProcess._handle.onexit (internal/child_process.js:213:12)
    at onErrorNT (internal/child_process.js:359:16)
    at _combinedTickCallback (internal/process/next_tick.js:74:11)
    at process._tickDomainCallback (internal/process/next_tick.js:122:9)
From previous event:
    at APMWrapper.module.exports.APMWrapper.getInstalled (/src/apm-wrapper.coffee:90:5)
    at Store._onPackagesChanged (/internal_packages/plugins/lib/packages-store.jsx:189:15)
    at Store._refreshInstalled (/internal_packages/plugins/lib/packages-store.jsx:165:10)
    at EventEmitter.eventHandler (/nix/store/xvsmh0ph14zk1jdl422c6bfdrdskqfsr-packaged-nylas-mail-2.0.31/share/nylas-mail/resources/app.asar/node_modules/reflux/src/PublisherMethods.js:36:22)
    at EventEmitter.emit (/nix/store/xvsmh0ph14zk1jdl422c6bfdrdskqfsr-packaged-nylas-mail-2.0.31/share/nylas-mail/resources/app.asar/node_modules/eventemitter3/index.js:72:35)
    at Function.trigger (/nix/store/xvsmh0ph14zk1jdl422c6bfdrdskqfsr-packaged-nylas-mail-2.0.31/share/nylas-mail/resources/app.asar/node_modules/reflux/src/PublisherMethods.js:52:26)
    at Object.functor [as refreshInstalledPackages] (/nix/store/xvsmh0ph14zk1jdl422c6bfdrdskqfsr-packaged-nylas-mail-2.0.31/share/nylas-mail/resources/app.asar/node_modules/reflux/src/createAction.js:32:56)
    at TabInstalled.componentDidMount (/internal_packages/plugins/lib/tab-installed.jsx:23:20)
    at measureLifeCyclePerf (/nix/store/xvsmh0ph14zk1jdl422c6bfdrdskqfsr-packaged-nylas-mail-2.0.31/share/nylas-mail/resources/app.asar/node_modules/react-dom/lib/ReactCompositeComponent.js:75:12)
    at /nix/store/xvsmh0ph14zk1jdl422c6bfdrdskqfsr-packaged-nylas-mail-2.0.31/share/nylas-mail/resources/app.asar/node_modules/react-dom/lib/ReactCompositeComponent.js:264:11
    at CallbackQueue.notifyAll (/nix/store/xvsmh0ph14zk1jdl422c6bfdrdskqfsr-packaged-nylas-mail-2.0.31/share/nylas-mail/resources/app.asar/node_modules/react-dom/lib/CallbackQueue.js:76:22)
    at ReactReconcileTransaction.close (/nix/store/xvsmh0ph14zk1jdl422c6bfdrdskqfsr-packaged-nylas-mail-2.0.31/share/nylas-mail/resources/app.asar/node_modules/react-dom/lib/ReactReconcileTransaction.js:80:26)
    at ReactReconcileTransaction.closeAll (/nix/store/xvsmh0ph14zk1jdl422c6bfdrdskqfsr-packaged-nylas-mail-2.0.31/share/nylas-mail/resources/app.asar/node_modules/react-dom/lib/Transaction.js:206:25)
    at ReactReconcileTransaction.perform (/nix/store/xvsmh0ph14zk1jdl422c6bfdrdskqfsr-packaged-nylas-mail-2.0.31/share/nylas-mail/resources/app.asar/node_modules/react-dom/lib/Transaction.js:153:16)
    at ReactUpdatesFlushTransaction.perform (/nix/store/xvsmh0ph14zk1jdl422c6bfdrdskqfsr-packaged-nylas-mail-2.0.31/share/nylas-mail/resources/app.asar/node_modules/react-dom/lib/Transaction.js:140:20)
    at Object.flushBatchedUpdates (/nix/store/xvsmh0ph14zk1jdl422c6bfdrdskqfsr-packaged-nylas-mail-2.0.31/share/nylas-mail/resources/app.asar/node_modules/react-dom/lib/ReactUpdates.js:172:19)
    at ReactDefaultBatchingStrategyTransaction.closeAll (/nix/store/xvsmh0ph14zk1jdl422c6bfdrdskqfsr-packaged-nylas-mail-2.0.31/share/nylas-mail/resources/app.asar/node_modules/react-dom/lib/Transaction.js:206:25)
    at ReactDefaultBatchingStrategyTransaction.perform (/nix/store/xvsmh0ph14zk1jdl422c6bfdrdskqfsr-packaged-nylas-mail-2.0.31/share/nylas-mail/resources/app.asar/node_modules/react-dom/lib/Transaction.js:153:16)
    at dispatchEvent (/nix/store/xvsmh0ph14zk1jdl422c6bfdrdskqfsr-packaged-nylas-mail-2.0.31/share/nylas-mail/resources/app.asar/node_modules/react-dom/lib/ReactEventListener.js:147:20)"
```
