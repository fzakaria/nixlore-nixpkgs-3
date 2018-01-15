From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: apache solr: CVE-2017-12629 & CVE-2017-3163
Date: Mon, 15 Jan 2018 01:36:22 +0000
Message-ID: <33876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33876
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

There are at least two potential long-term security issues with the `solr` version in 17.09 (and potentially unstable):

- CVE-2017-3163:
  When using the Index Replication feature, Apache Solr nodes can pull index files from a master/leader node using an HTTP API which accepts a file name. However, Solr before 5.5.4 and 6.x before 6.4.1 did not validate the file name, hence it was possible to craft a special request involving path traversal, leaving any file readable to the Solr server process exposed. Solr servers protected and restricted by firewall rules and/or authentication would not be at risk since only trusted clients and users would gain direct HTTP access.

- CVE-2017-12629
  Remote code execution occurs in Apache Solr before 7.1 with Apache Lucene before 7.1 by exploiting XXE in conjunction with use of a Config API add-listener command to reach the RunExecutableListener class. Elasticsearch, although it uses Lucene, is NOT vulnerable to this. Note that the XML external entity expansion vulnerability occurs in the XML Query Parser which is available, by default, for any query request with parameters deftype=xmlparser and can be exploited to upload malicious data to the /upload request handler or as Blind XXE using ftp wrapper in order to read arbitrary local files from the Solr server. Note also that the second vulnerability relates to remote code execution using the RunExecutableListener available on all affected versions of Solr.

CC maintainers of solr: @rickynils @domenkozar

From what I can see with a simple search through nixpkgs the following packages are also potentially affected by this (since they ship their own copy of solr):

- riak 2.2.0 (CC @cstrahan @mdaiter)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/33876
