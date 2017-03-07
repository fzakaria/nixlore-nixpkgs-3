From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gpsbabel: fix darwin build
Date: Tue, 07 Mar 2017 21:33:50 +0000
Message-ID: <23572.c284866440@nixpkgs.nixlore.dev>
In-Reply-To: <23572@nixpkgs.nixlore.dev>
References: <23572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23572#issuecomment-284866440
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's a peculiar error. Looking at the gpsbabel source it seems to use
```C++
QDateTime dt = QDateTime::fromTime_t(time);
dt = dt.toTimeSpec(Qt::UTC);
QString dts = dt.toString("ddd MMM dd hh:mm:ss yyyy");
cout.replace("__DATE_AND_TIME__", dts);
```
and looking at the QT 4.8 documentation for [toString](https://doc.qt.io/qt-4.8/qdatetime.html#toString) it should interpret MMM as "the abbreviated localized month name (e.g. 'Jan' to 'Dec')" but it actually seems to translate only the last two Ms ("the month as number with a leading zero (01-12)").

Not sure what to make of this. Seems almost like a QT bug.
