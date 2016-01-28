From: "jgillich" <jgillich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: acme: nginx is required to serve challenge, but does not start without certs
Date: Thu, 28 Jan 2016 18:05:41 +0000
Message-ID: <12655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12655
X-GitHub-Login: jgillich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've enabled the acme service and configured nginx to serve the challenges. I also have a few virtualhosts that use the certificates that will be written by acme. Now, I've ran into a chicken-and-egg-problem: acme will create the certs only if nginx serves the challenges, but nginx does not start because the certs do not exist.

```
Jan 28 18:50:53 apu systemd[1]: Started Nginx Web Server.
Jan 28 18:50:53 apu polkitd[18970]: Unregistered Authentication Agent for unix-process:32425:32271023 (system bus name :1.32, object path /org/freedesktop/PolicyKit1/AuthenticationAgent, locale en_US.UTF-8) (dis
Jan 28 18:50:53 apu nginx[32436]: nginx: [emerg] BIO_new_file("/var/lib/acme/gillich.me/fullchain.pem") failed (SSL: error:02001002:system library:fopen:No such file or directory:fopen('/var/lib/acme/gillich.me/
Jan 28 18:50:53 apu systemd[1]: nginx.service: Main process exited, code=exited, status=1/FAILURE
```

I am undecided about how to solve this. Some options:
- Create self-signed certificates (requires reload)
- Stop running webserver and start a new one to serve challenges (requires stopping and starting)

Both would require knowledge of the webserver that is actually used on port 80.

@fpletz

---
GitHub: https://github.com/NixOS/nixpkgs/issues/12655
