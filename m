From: "aljce" <aljce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Grafana phantomjs png rendering failure.
Date: Mon, 25 Jul 2016 14:07:47 +0000
Message-ID: <17182.c234963203@nixpkgs.nixlore.dev>
In-Reply-To: <17182@nixpkgs.nixlore.dev>
References: <17182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17182#issuecomment-234963203
X-GitHub-Login: aljce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The fix doesn't fully solve the issue I think we need to patch phantomjs' dynamic dependencies. I now get a png that looks like this:
![notfoundgrafana](https://cloud.githubusercontent.com/assets/10640231/17104093/61a80ae4-524f-11e6-81e0-b243ea8e29ae.png)
And when I look through `journalctl` I see the following error:

``` sh
msg="PhantomRenderer::renderToPng url [http://localhost:3000/dashboard-solo/new?panelId=1&from=1469433180340&to=1469454780341&width=1000&height=500]"
Jul 25 13:53:04 grafana grafana-server[275]: Error: undefined is not an object (evaluating 'b.$$route.pageClass')
Jul 25 13:53:04 grafana grafana-server[275]: http://localhost:3000/public/app/boot.8ba215a1.js:28:59476
Jul 25 13:53:04 grafana grafana-server[275]: $broadcast@http://localhost:3000/public/app/boot.8ba215a1.js:36:69848
Jul 25 13:53:04 grafana grafana-server[275]: http://localhost:3000/public/app/boot.8ba215a1.js:8:110832
Jul 25 13:53:04 grafana grafana-server[275]: h@http://localhost:3000/public/app/boot.8ba215a1.js:36:36230
Jul 25 13:53:04 grafana grafana-server[275]: http://localhost:3000/public/app/boot.8ba215a1.js:36:36402
Jul 25 13:53:04 grafana grafana-server[275]: $eval@http://localhost:3000/public/app/boot.8ba215a1.js:36:68457
Jul 25 13:53:04 grafana grafana-server[275]: $digest@http://localhost:3000/public/app/boot.8ba215a1.js:36:66970
Jul 25 13:53:04 grafana grafana-server[275]: $apply@http://localhost:3000/public/app/boot.8ba215a1.js:36:68747
Jul 25 13:53:04 grafana grafana-server[275]: http://localhost:3000/public/app/boot.8ba215a1.js:34:61513
Jul 25 13:53:04 grafana grafana-server[275]: g@http://localhost:3000/public/app/boot.8ba215a1.js:35:8417
Jul 25 13:53:04 grafana grafana-server[275]: h@http://localhost:3000/public/app/boot.8ba215a1.js:34:38469
Jul 25 13:53:04 grafana grafana-server[275]: ha@http://localhost:3000/public/app/boot.8ba215a1.js:34:38748
Jul 25 13:53:04 grafana grafana-server[275]: http://localhost:3000/public/app/boot.8ba215a1.js:10:36668
Jul 25 13:53:04 grafana grafana-server[275]: O@http://localhost:3000/public/app/boot.8ba215a1.js:6:1544
Jul 25 13:53:04 grafana grafana-server[275]: K@http://localhost:3000/public/app/boot.8ba215a1.js:6:1173
Jul 25 13:53:04 grafana grafana-server[275]: when@http://localhost:3000/public/app/boot.8ba215a1.js:6:4847
Jul 25 13:53:04 grafana grafana-server[275]: run@http://localhost:3000/public/app/boot.8ba215a1.js:6:3886
Jul 25 13:53:04 grafana grafana-server[275]: _drain@http://localhost:3000/public/app/boot.8ba215a1.js:5:106318
Jul 25 13:53:04 grafana grafana-server[275]: drain@http://localhost:3000/public/app/boot.8ba215a1.js:5:78654
Jul 25 13:53:04 grafana grafana-server[275]:   http://localhost:3000/public/app/boot.8ba215a1.js:36
```

ping @grahamc 
and @cransom does phantomjs work for you?
