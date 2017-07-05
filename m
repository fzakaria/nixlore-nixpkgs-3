From: "richardlarocque" <richardlarocque@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Mosquitto service default config is insecure
Date: Wed, 05 Jul 2017 01:20:33 +0000
Message-ID: <27130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27130
X-GitHub-Login: richardlarocque
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
The out-of-the-box configuration of Mosquitto will accept *any* password.  The `service.mosquitto.users.foo.password` setting is irrelevant.

### Steps to reproduce
I don't think these details make much difference, but I'll document them here just the same.

1. Set up Mosquitto with TLS.
2. Set up a user with some ACLs and a password.
3. Use `mosquitto_sub` to connect as this user.  Note that the password argument is irrelevant.

```
mosquitto_sub -h localhost -p 8883 -t 'foo/#' -d -u richard -P blargh --cafile /etc/ssl/certs/ca-bundle.crt
mosquitto_sub -h localhost -p 8883 -t 'foo/#' -d -u richard -P otherPW --cafile /etc/ssl/certs/ca-bundle.crt
```

## Technical details
The problem seems to be that the `password_file` option is not specified.  An effective work-around is:
```
services.mosquitto.extraConf = "password_file /var/lib/mosquitto/passwd";
```

It seems this is expected behavior.  See this matrix at: http://www.steves-internet-guide.com/mqtt-username-password-example/

* System: NixOS 17.03 (deployed with NixOps)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/27130
