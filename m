From: "sjau" <sjau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add Apache Guacamole
Date: Wed, 09 Aug 2023 10:24:50 +0000
Message-ID: <17879.c1671064544@nixpkgs.nixlore.dev>
In-Reply-To: <17879@nixpkgs.nixlore.dev>
References: <17879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17879#issuecomment-1671064544
X-GitHub-Login: sjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you maybe have a user-mapping.xml entry on how to connect to Win10 or Win11? I tried rdp with and without NLA but can't get achieve any connection. I keep getting immediately disconnected:
```
12:35:08.261 [http-nio-8080-exec-2] INFO  o.a.g.tunnel.TunnelRequestService - User "myUser" connected to connection "Win10".
12:35:08.648 [http-nio-8080-exec-6] INFO  o.a.g.tunnel.TunnelRequestService - User "myUser" disconnected from connection "Win10". Duration: 387 milliseconds
```
I found a solution here for Win10 (didn't test Win11 yet): https://lists.apache.org/thread/6kjh9p99v6z572b1ydo4zbkhnrc5p7nt

> start gpedit.msc
>
> Go to Computer Configuration/Administrative Templates/Windows Components/Remote Desktop Services/Remote Desktop Session Host/Security/Require use of specific security layer for remote (RDP) connections

And my user-mapping.xml looks now like this:
```
<?xml version="1.0" encoding="UTF-8"?>
<user-mapping>
     <authorize
            username="myUser"
            password="e0...."
            encoding="sha256">
        <connection name="ServerSSH">
            <protocol>ssh</protocol>
            <param name="hostname">10.10.10.7</param>
            <param name="port">22</param>
        </connection>
        <connection name="Win10">
            <protocol>rdp</protocol>
            <param name="hostname">10.10.10.165</param>
            <param name="port">3389</param>
            <param name="security">rdp</param>
        </connection>
    </authorize>
</user-mapping>
```
And in the Windows 10 Remote Host settings, make sure that NLA (`[  ] Allow connections only from computers running Remote with Network Level Authentication (recommended)`) is not checked.

Will test Windows 11 later.

Thanks for all the hard work on packaging that.
