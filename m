From: "azazel75" <azazel75@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Prometheus: upgrade configuration module to use the 2.x package
Date: Wed, 05 Sep 2018 13:24:35 +0000
Message-ID: <46069.c418729094@nixpkgs.nixlore.dev>
In-Reply-To: <46069@nixpkgs.nixlore.dev>
References: <46069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46069#issuecomment-418729094
X-GitHub-Login: azazel75
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would also favor a `prometheus2` module name as the recommended way to migrate from 1.x to 2.x is actually to run the two instances in parallel, see https://prometheus.io/docs/prometheus/latest/migration/#storage . I can make the necessary changes. @fpletz what options slightly changed? I only stumbled upon the recording and alerting rules (which are just superficially managed by the module) and the "alert manager service discovery" stuff (see https://prometheus.io/docs/prometheus/latest/migration/#alertmanager-service-discovery ) which my revised module handles "statically" as it was in 1.x (leaving the possibility to the user to use the textual rephresentation to specify a more "advanced" configuration)
