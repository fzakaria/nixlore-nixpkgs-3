From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Clojure doesn't list all dependencies on classpath
Date: Sun, 18 Feb 2018 22:00:27 +0000
Message-ID: <35136.c366551781@nixpkgs.nixlore.dev>
In-Reply-To: <35136@nixpkgs.nixlore.dev>
References: <35136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35136#issuecomment-366551781
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hm, no there is definitely something fishy with tools.deps. It finds the jar, but doesn't find the jar's dependencies:
```
[nix-shell:~/checkout/hackberryhike.com]$ clj -Stree
org.clojure/data.json 0.2.6
org.clojure/clojure 1.9.0
  org.clojure/core.specs.alpha 0.1.24
  org.clojure/spec.alpha 0.1.143
org.clojure/data.zip 0.1.2
com.cognitect/transit-cljs 0.8.239
  com.cognitect/transit-js 0.8.846
org.clojure/clojurescript clojurescript/target/clojurescript-0.0-SNAPSHOT.jar
commons-io/commons-io 2.5
rum/rum 0.10.8
  sablono/sablono 0.7.7
org.clojure/data.xml 0.2.0-alpha2
reagent/reagent 0.8.0-alpha2
  cljsjs/react-dom 15.6.2-0
  cljsjs/react 15.6.2-0
  cljsjs/react-dom-server 15.6.2-0
  cljsjs/create-react-class 15.6.2-0
org.clojure/core.async 0.3.441
  org.clojure/tools.analyzer.jvm 0.7.0
    org.clojure/tools.analyzer 0.6.9
    org.clojure/tools.reader 1.0.0-beta4
    org.clojure/core.memoize 0.5.9
      org.clojure/core.cache 0.6.5
        org.clojure/data.priority-map 0.0.7
    org.ow2.asm/asm-all 4.2
```
